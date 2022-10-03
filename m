From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] directoryListingUpdater: init; enlightenment.enlightenment: add update script
Date: Mon, 03 Oct 2022 22:31:29 +0000
Message-ID: <191369.rc986288530@nixpkgs.nixlore.dev>
In-Reply-To: <191369.rc985078771@nixpkgs.nixlore.dev>
References: <191369@nixpkgs.nixlore.dev> <191369.rc985078771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191369#discussion_r986288530
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/scripts/list-directory-versions b/pkgs/common-updater/scripts/list-directory-versions
> @@ -0,0 +1,47 @@
> [...]
> +        with open(file, "a") as f:
> +            f.write(f"# Listing versions for {pname} from {url}\n")
> +
> +    page = requests.get(url)
> +    soup = BeautifulSoup(page.content, "html.parser")
> +    links = soup.find_all("a")
> +    for link in links:
> +        link_url = link["href"]

Done.
