From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad-driver-podman: 0.3.0 -> 0.4.0
Date: Mon, 22 Aug 2022 13:02:19 +0000
Message-ID: <183577.c1222328829@nixpkgs.nixlore.dev>
In-Reply-To: <183577@nixpkgs.nixlore.dev>
References: <183577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183577#issuecomment-1222328829
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building fails while it fails to fetch dependencies
```
go: downloading github.com/godbus/dbus/v5 v5.1.0
go: downloading github.com/json-iterator/go v1.1.12
go: downloading github.com/Masterminds/sprig v2.22.0+incompatible
go: downloading github.com/bgentry/speakeasy v0.1.0
go: downloading github.com/posener/complete v1.2.3
go: downloading github.com/prometheus/client_golang v1.12.1
go: downloading golang.org/x/mod v0.6.0-dev.0.20220106191415-9b9b3d81d5e3
go: downloading github.com/modern-go/concurrent v0.0.0-20180306012644-bacd9c7ef1dd
go: downloading github.com/modern-go/reflect2 v1.0.2
go: downloading github.com/Masterminds/goutils v1.1.1
go: downloading github.com/Masterminds/semver v1.5.0
go: downloading github.com/google/uuid v1.3.0
go: downloading github.com/huandu/xstrings v1.3.2
go: downloading github.com/imdario/mergo v0.3.12
go: downloading github.com/prometheus/client_model v0.2.0
go: downloading github.com/prometheus/common v0.34.0
go: downloading github.com/beorn7/perks v1.0.1
go: downloading github.com/cespare/xxhash/v2 v2.1.2
go: downloading github.com/prometheus/procfs v0.7.3
go: downloading github.com/matttproud/golang_protobuf_extensions v1.0.2-0.20181231171920-c182affec369
github.com/hashicorp/nomad-driver-podman imports
        github.com/hashicorp/nomad/nomad/structs imports
        github.com/hashicorp/vault/api imports
        github.com/hashicorp/vault/sdk/helper/jsonutil imports
        github.com/hashicorp/vault/sdk/helper/compressutil imports
        github.com/pierrec/lz4: github.com/pierrec/lz4@v2.6.1+incompatible: read tcp 10.172.12.0:59982->142.250.185.240:443: read: connection reset 
```
