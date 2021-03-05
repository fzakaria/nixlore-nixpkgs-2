From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf: 3.15.2 -> 3.15.5
Date: Fri, 05 Mar 2021 17:02:10 +0000
Message-ID: <115193.c791551382@nixpkgs.nixlore.dev>
In-Reply-To: <115193@nixpkgs.nixlore.dev>
References: <115193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115193#issuecomment-791551382
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building python3Packages.google-cloud-kms because it uses protobuf and it fails with some strange error I couldn't solve 

```
  adding 'google_cloud_kms-2.2.0.dist-info/top_level.txt'
  adding 'google_cloud_kms-2.2.0.dist-info/RECORD'
  removing build/bdist.linux-x86_64/wheel
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/google-cloud-kms-2.2.0/dist /build/google-cloud-kms-2.2.0
  Processing ./google_cloud_kms-2.2.0-py2.py3-none-any.whl
  ERROR: Could not find a version that satisfies the requirement libcst>=0.2.5 (from google-cloud-kms)
  ERROR: No matching distribution found for libcst>=0.2.5
builder for '/nix/store/hy4jqw5m3c2jqmavgd2g1y1v17mzfdm4-python3.8-google-cloud-kms-2.2.0.drv' failed with exit code 1
error: build of '/nix/store/hy4jqw5m3c2jqmavgd2g1y1v17mzfdm4-python3.8-google-cloud-kms-2.2.0.drv' failed
```

Probably unrelated to this PR.
