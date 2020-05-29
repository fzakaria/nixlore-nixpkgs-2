From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: google-cloud-sdk: install with optional components
Date: Fri, 29 May 2020 13:56:16 +0000
Message-ID: <89173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89173
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`gcloud` provides more things inside [components](https://cloud.google.com/sdk/docs/components?hl=en), like the Cloud * Emulators.

The nixpkgs derivation should allow to specify some of these additional components, and integrate them.

```
$ gcloud beta emulators datastore start
You need the [cloud-datastore-emulator] component to use the Google
Cloud Datastore emulator.
ERROR: (gcloud.beta.emulators.datastore.start) You cannot perform this action because this Cloud SDK installation is managed by an external package manager.
Please consider using a separate installation of the Cloud SDK created through the default mechanism described at: https://cloud.google.com/sdk/
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89173
