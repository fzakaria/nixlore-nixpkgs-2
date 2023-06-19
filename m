From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab-container-registry: 3.76.0 -> 3.77.0
Date: Mon, 19 Jun 2023 10:22:03 +0000
Message-ID: <238555.c1596922554@nixpkgs.nixlore.dev>
In-Reply-To: <238555@nixpkgs.nixlore.dev>
References: <238555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238555#issuecomment-1596922554
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is one failed build test:

```
error: builder for '/nix/store/4826npgqcfyfzzma6zn5s3k6n0acri3p-gitlab-container-registry-3.77.0.drv' failed with exit code 1;
       last 10 log lines:
       > time="2023-06-19T10:19:08Z" level=info msg="deleting manifest metadata in batches" batch_count=1 batch_max_size=100 go_version=go1.20.5 version=unknown
       > time="2023-06-19T10:19:08Z" level=info msg="preparing batch" batch_number=1 batch_total=1 go_version=go1.20.5 version=unknown
       > time="2023-06-19T10:19:08Z" level=info msg="deleting batch" batch_number=1 go_version=go1.20.5 manifests=2 tags=2 total=4 version=unknown
       > time="2023-06-19T10:19:08Z" level=info msg="batch deleted" batch_number=1 count=4 duration_s=2.0248e-05 go_version=go1.20.5 version=unknown
       > time="2023-06-19T10:19:08Z" level=info msg="manifest metadata deleted" duration_s=5.7226e-05 go_version=go1.20.5 version=unknown
       > OOPS: 44 passed, 1 skipped, 1 FAILED
       > --- FAIL: Test (84.72s)
       > FAIL
       > FAIL   github.com/docker/distribution/registry/storage/driver/inmemory 92.565s
       > FAIL
       For full logs, run 'nix log /nix/store/4826npgqcfyfzzma6zn5s3k6n0acri3p-gitlab-container-registry-3.77.0.drv'.
```
