From: "InLaw" <InLaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: google-cloud-sdk - install additional components: gcloud components install cloud-build-local
Date: Thu, 01 Oct 2020 14:27:21 +0000
Message-ID: <99280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99280
X-GitHub-Login: InLaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
gcloud components install cloud-build-local
ERROR: (gcloud.components.install) You cannot perform this action because this Cloud SDK installation is managed by an external package manager.
Please consider using a separate installation of the Cloud SDK created through the default mechanism described at: https://cloud.google.com/sdk/
```
**To Reproduce**
```
nix-env -i google-cloud-sdk
gcloud components install cloud-build-local
```
```
cloud components list

Your current Cloud SDK version is: 306.0.0
The latest available version is: 312.0.0

+---------------------------------------------------------------------------------------------------------------+
|                                                   Components                                                  |
+------------------+------------------------------------------------------+--------------------------+----------+
|      Status      |                         Name                         |            ID            |   Size   |
+------------------+------------------------------------------------------+--------------------------+----------+
| Update Available | BigQuery Command Line Tool                           | bq                       |  < 1 MiB |
| Update Available | Cloud SDK Core Libraries                             | core                     | 16.1 MiB |
| Update Available | Cloud Storage Command Line Tool                      | gsutil                   |  3.5 MiB |
| Not Installed    | App Engine Go Extensions                             | app-engine-go            |  4.9 MiB |
| Not Installed    | Appctl                                               | appctl                   | 21.0 MiB |
| Not Installed    | Cloud Bigtable Command Line Tool                     | cbt                      |  7.7 MiB |
| Not Installed    | Cloud Bigtable Emulator                              | bigtable                 |  6.6 MiB |
| Not Installed    | Cloud Datalab Command Line Tool                      | datalab                  |  < 1 MiB |
| Not Installed    | Cloud Datastore Emulator                             | cloud-datastore-emulator | 18.4 MiB |
| Not Installed    | Cloud Firestore Emulator                             | cloud-firestore-emulator | 41.0 MiB |
| Not Installed    | Cloud Pub/Sub Emulator                               | pubsub-emulator          | 34.9 MiB |
| Not Installed    | Cloud SQL Proxy                                      | cloud_sql_proxy          |  7.5 MiB |
| Not Installed    | Cloud Spanner Emulator                               | cloud-spanner-emulator   | 21.4 MiB |
| Not Installed    | Emulator Reverse Proxy                               | emulator-reverse-proxy   | 14.5 MiB |
| Not Installed    | Google Cloud Build Local Builder                     | cloud-build-local        |  6.0 MiB |
| Not Installed    | Google Container Registry's Docker credential helper | docker-credential-gcr    |  1.8 MiB |
| Not Installed    | Kind                                                 | kind                     |  4.5 MiB |
| Not Installed    | Kustomize                                            | kustomize                | 25.9 MiB |
| Not Installed    | Minikube                                             | minikube                 | 24.1 MiB |
| Not Installed    | Nomos CLI                                            | nomos                    | 17.7 MiB |
| Not Installed    | Skaffold                                             | skaffold                 | 14.5 MiB |
| Not Installed    | anthos-auth                                          | anthos-auth              | 16.0 MiB |
| Not Installed    | gcloud Alpha Commands                                | alpha                    |  < 1 MiB |
| Not Installed    | gcloud Beta Commands                                 | beta                     |  < 1 MiB |
| Not Installed    | gcloud app Java Extensions                           | app-engine-java          | 59.5 MiB |
| Not Installed    | gcloud app Python Extensions                         | app-engine-python        |  6.1 MiB |
| Not Installed    | gcloud app Python Extensions (Extra Libraries)       | app-engine-python-extras | 27.1 MiB |
| Not Installed    | kpt                                                  | kpt                      | 11.1 MiB |
| Not Installed    | kubectl                                              | kubectl                  |  < 1 MiB |
+------------------+------------------------------------------------------+--------------------------+----------+

```
**Expected behavior**
install the component (e.g. cloud-build-local)

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**

**Notify maintainers**

@pradyuman
@stephenmw
@zimbatm

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.9, NixOS, 20.03.2652.076c67fdea6 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(ae): `"OsUnstable-21.03pre243854.2a14d21224f, NxUnstable-21.03pre243968.2a35f664394, home-manager-20.03, nixos-20.03.3002.773ef5ae783"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99280
