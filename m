From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] vscode-extensions.2gua.rainbow-brackets: init at 0.0.6
Date: Tue, 02 Aug 2022 13:41:29 +0000
Message-ID: <183988.rc935611588@nixpkgs.nixlore.dev>
In-Reply-To: <183988.patch.ac10e4f1ce3b@nixpkgs.nixlore.dev>
References: <183988@nixpkgs.nixlore.dev> <183988.patch.ac10e4f1ce3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183988#discussion_r935611588
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -1972,6 +1987,22 @@ let
> [...]
> +          name = "Data Preview";
> +          publisher = "Random Fractal Inc";
> +          version = "2.3.0";
> +          shar256 = "DaI1/6IMQ44HrBM9tc04DGZmdlLdk1lVVMkMCa6cMHA=";
> +        };
> +        meta = with lib; {
> +          changelog = "https://github.com/RandomFractals/vscode-data-preview/blob/master/CHANGELOG.md";
> +          description = "Data Preview u7533 extension for importing outbox_tray viewing mag_right slicing hocho dicing game_die charting bar_chart & exporting inbox_tray large .json array .arrow .avro .parquet data files, .config .env .properties .ini .yml configurations files, .csv/.tsv & .xlsx/.xlsb Excel files and .md markdown tables with Perspective - streaming data analytics WebAssembly library.";

Description is too long. There is a longDescription for that.

https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
