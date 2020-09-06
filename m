From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Newly introduced YAML formatter does not allow hexadecimal escapes (or other escapes) in strings
Date: Sun, 06 Sep 2020 21:17:05 +0000
Message-ID: <97310.c687904039@nixpkgs.nixlore.dev>
In-Reply-To: <97310@nixpkgs.nixlore.dev>
References: <97310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97310#issuecomment-687904039
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would `lib.hexByte` work even if the user does not control the resulting string (in the case of `(pkgs.formats.yaml {}).generate`)?

The other problem is unicode characters

![image](https://user-images.githubusercontent.com/20448408/92335681-2f0e8580-f067-11ea-815c-ce11ff519ed7.png)
![image](https://user-images.githubusercontent.com/20448408/92335696-6d0ba980-f067-11ea-83eb-ece3b6ff9da0.png)
