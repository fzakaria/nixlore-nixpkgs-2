From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-collector-contrib: 0.44.0 -> 0.45.0
Date: Sat, 19 Feb 2022 02:46:43 +0000
Message-ID: <160763.c1045606796@nixpkgs.nixlore.dev>
In-Reply-To: <160763@nixpkgs.nixlore.dev>
References: <160763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160763#issuecomment-1045606796
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can repro locally too:
```
> nix-build -A opentelemetry-collector-contrib
these derivations will be built:
  /nix/store/mzwm5p4q80bzr0b6z969prkk6z4jr0q2-opentelemetry-collector-contrib-0.45.0.drv
error: error: builder for '/nix/store/mzwm5p4q80bzr0b6z969prkk6z4jr0q2-opentelemetry-collector-contrib-0.45.0.drv' failed with exit code 1;
       last 10 log lines:
       > github.com/open-telemetry/opentelemetry-collector-contrib/receiver/prometheusreceiver
       > github.com/open-telemetry/opentelemetry-collector-contrib/receiver/kubeletstatsreceiver
       > k8s.io/client-go/informers/scheduling
       > github.com/open-telemetry/opentelemetry-collector-contrib/receiver/prometheusexecreceiver
       > github.com/open-telemetry/opentelemetry-collector-contrib/receiver/simpleprometheusreceiver
       > k8s.io/client-go/informers/rbac
       > k8s.io/client-go/informers/storage
       > k8s.io/client-go/informers
       > github.com/open-telemetry/opentelemetry-collector-contrib/receiver/k8sclusterreceiver
       > github.com/open-telemetry/opentelemetry-collector-contrib/extension/storage/dbstorage
       For full logs, run 'nix log /nix/store/mzwm5p4q80bzr0b6z969prkk6z4jr0q2-opentelemetry-collector-contrib-0.45.0.drv'.
```
