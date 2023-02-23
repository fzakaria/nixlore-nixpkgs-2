From: "puppe" <puppe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/paperless: download NLTK data
Date: Thu, 23 Feb 2023 15:11:25 +0000
Message-ID: <215750.c1441953857@nixpkgs.nixlore.dev>
In-Reply-To: <215750@nixpkgs.nixlore.dev>
References: <215750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215750#issuecomment-1441953857
X-GitHub-Login: puppe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And BTW, it will not re-download the data if there is no update:

```
Feb 23 16:04:11 giles paperless-download-nltk-data-start[1039731]: [nltk_data] Downloading package punkt to /var/lib/paperless/nltk...
Feb 23 16:04:11 giles paperless-download-nltk-data-start[1039731]: [nltk_data]   Package punkt is already up-to-date!
Feb 23 16:04:11 giles paperless-download-nltk-data-start[1039731]: [nltk_data] Downloading package snowball_data to
Feb 23 16:04:11 giles paperless-download-nltk-data-start[1039731]: [nltk_data]     /var/lib/paperless/nltk...
Feb 23 16:04:11 giles paperless-download-nltk-data-start[1039731]: [nltk_data]   Package snowball_data is already up-to-date!
Feb 23 16:04:11 giles paperless-download-nltk-data-start[1039731]: [nltk_data] Downloading package stopwords to
Feb 23 16:04:11 giles paperless-download-nltk-data-start[1039731]: [nltk_data]     /var/lib/paperless/nltk...
Feb 23 16:04:11 giles paperless-download-nltk-data-start[1039731]: [nltk_data]   Package stopwords is already up-to-date!
```
