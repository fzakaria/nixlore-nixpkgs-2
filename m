From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.py-air-control: init at 2.1.0
Date: Fri, 27 Nov 2020 18:52:54 +0000
Message-ID: <105078.rc531732389@nixpkgs.nixlore.dev>
In-Reply-To: <105078.rc531360554@nixpkgs.nixlore.dev>
References: <105078@nixpkgs.nixlore.dev> <105078.rc531360554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105078#discussion_r531732389
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-air-control/default.nix b/pkgs/development/python-modules/py-air-control/default.nix
> @@ -0,0 +1,23 @@
> +{ buildPythonPackage, coapthon3, fetchPypi, lib, pycryptodomex }:

It's the former.

To give more context: I am using `py-air-control` as a library in [another Python module](https://github.com/urbas/py-air-control-exporter). Here's [an example of how it's used](https://github.com/urbas/py-air-control-exporter/blob/master/py_air_control_exporter/metrics.py#L5).

The final goal is to continuously measure air quality, publish the measurements to Prometheus, and visualize in Grafana (all in NixOS on a Raspberry Pi). I hope this makes sense.
