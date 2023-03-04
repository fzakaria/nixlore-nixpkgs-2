From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rPackages: sparklyr environment variables
Date: Sat, 04 Mar 2023 00:40:12 +0000
Message-ID: <219439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219439
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR sets the default SPARK_HOME and JAVA_HOME for R's sparklyr package using a patch for .onload. Preset value take precedence. SPARK_HOME points to python3Packages.pyspark rather than pkgs.spark because the former is actively maintained.

Is there a way to automatically infer and set the python version in this line?
```
${pkgs.python3Packages.pyspark}/lib/python3.10/site-packages/pyspark
```
@alexvorobiev

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/219439
base-commit: bebc55113c2b68611ddebc7236779a1635ece703
