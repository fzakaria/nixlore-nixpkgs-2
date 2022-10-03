From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] directoryListingUpdater: init; enlightenment.enlightenment: add update script
Date: Mon, 03 Oct 2022 22:30:05 +0000
Message-ID: <191369.rc986287876@nixpkgs.nixlore.dev>
In-Reply-To: <191369.rc985076935@nixpkgs.nixlore.dev>
References: <191369@nixpkgs.nixlore.dev> <191369.rc985076935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191369#discussion_r986287876
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/scripts/list-directory-versions b/pkgs/common-updater/scripts/list-directory-versions
> @@ -0,0 +1,47 @@
> [...]
> +import re
> +from bs4 import BeautifulSoup
> +
> +parser = argparse.ArgumentParser(description="lists all available versions listed for a package in a site.")
> +
> +os.environ.get('UPDATE_NIX_PNAME', '')
> +
> +parser.add_argument("--pname", default=os.environ.get('UPDATE_NIX_PNAME', ''), help="Name of the package.")

Done
