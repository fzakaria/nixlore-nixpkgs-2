From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-apcupsd-exporter: 0.2.0 -> 0.3.0
Date: Sat, 19 Mar 2022 21:00:58 +0000
Message-ID: <164896.rc830526824@nixpkgs.nixlore.dev>
In-Reply-To: <164896.rc830526143@nixpkgs.nixlore.dev>
References: <164896@nixpkgs.nixlore.dev> <164896.rc830526143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164896#discussion_r830526824
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/apcupsd-exporter.nix b/pkgs/servers/monitoring/prometheus/apcupsd-exporter.nix
> @@ -2,16 +2,16 @@
> [...]
> -    sha256 = "0gjj23qdjs7rqimq95rbfw43m4l6g73j840svxjlmpd1vzzz2v2q";
> +    sha256 = "sha256-c0LsUqpJbmWQmbmSGdEy7Bbk20my6iWNLeqtU5BjYlw=";
>    };
>  
> -  vendorSha256 = "09x8y8pmgfn897hvnk122ry460y12b8a7y5fafri5wn9vxab9r82";
> +  vendorSha256 = "sha256-bvLwHLviIAGmxYY1O0wFDWAMginEUklicrbjIbbPuUw=";
>  
>    doCheck = false;

Looks good, removed:

```
running tests
=== RUN   TestUPSCollector
=== RUN   TestUPSCollector/empty
=== RUN   TestUPSCollector/full
--- PASS: TestUPSCollector (0.00s)
    --- PASS: TestUPSCollector/empty (0.00s)
    --- PASS: TestUPSCollector/full (0.00s)
PASS
ok      github.com/mdlayher/apcupsd_exporter    0.005s

```
