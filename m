From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: disable flaky test in prometheus component
Date: Wed, 26 May 2021 01:19:08 +0000
Message-ID: <124444.rc639336164@nixpkgs.nixlore.dev>
In-Reply-To: <124444.rc639333179@nixpkgs.nixlore.dev>
References: <124444@nixpkgs.nixlore.dev> <124444.rc639333179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124444#discussion_r639336164
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -678,6 +678,8 @@ in with py.pkgs; buildPythonApplication rec {
>      "--deselect tests/components/shelly/test_config_flow.py::test_zeroconf_sleeping_device_error"
>      "--deselect tests/components/shelly/test_config_flow.py::test_zeroconf_sleeping_device_error"
>      "--deselect tests/components/shelly/test_config_flow.py::test_zeroconf_require_auth"
> +    # prometheus/test_init.py: Flaky test case

Added the full test log into the commit message and updated the comment to be more informative.
