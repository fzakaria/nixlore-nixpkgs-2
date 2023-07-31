From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speedtest-exporter: Remove
Date: Mon, 31 Jul 2023 11:22:31 +0000
Message-ID: <246320.rc1279158342@nixpkgs.nixlore.dev>
In-Reply-To: <246320.patch.9738ead17fb2@nixpkgs.nixlore.dev>
References: <246320@nixpkgs.nixlore.dev> <246320.patch.9738ead17fb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246320#discussion_r1279158342
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1620,6 +1620,7 @@ mapAliases ({
>    speech_tools = throw "'speech_tools' has been renamed to/replaced by 'speech-tools'"; # Converted to throw 2022-02-22
>    speedometer = throw "speedometer has been removed: abandoned by upstream"; # Added 2022-04-24
>    speedtest_cli = throw "'speedtest_cli' has been renamed to/replaced by 'speedtest-cli'"; # Converted to throw 2022-02-22
> +  speedtest-exporter = throw "'speedtest-exporter' has been renamed removed as unmaintained"; # Added 2023-07-31

Please remove "renamed" :-)

Also, please add an entry for prometheus-speedtest-exporter.

Perhaps split in two commits? Or say something about the project being packaged twice?
