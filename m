From: "ace280" <ace280@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meld: shows "empty folder" for non-empty folders
Date: Fri, 16 Jun 2023 09:11:04 +0000
Message-ID: <206066.c1594372149@nixpkgs.nixlore.dev>
In-Reply-To: <206066@nixpkgs.nixlore.dev>
References: <206066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206066#issuecomment-1594372149
X-GitHub-Login: ace280
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for raising this report. I can confirm that it is all about the filters. In meld's basic setting it filters out many file types. 

In my case I wanted to compare two folders containing JPGs. but as long as the check mark is set for 'media' it wouldn't show any of those files. In fact it showed no files at all to be in those folders, as even the thumbs.db and the like where filtered with the 'OS-specific metadata'-filter.

This is on meld 3.22.0 running on Windows 10.

![grafik](https://github.com/NixOS/nixpkgs/assets/25365744/a6637d6e-4f15-466c-8f4c-28764913bada)
