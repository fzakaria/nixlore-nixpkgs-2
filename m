From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snipe-it: init at 5.4.3 + module
Date: Fri, 11 Mar 2022 09:01:01 +0000
Message-ID: <158586.c1064909400@nixpkgs.nixlore.dev>
In-Reply-To: <158586@nixpkgs.nixlore.dev>
References: <158586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158586#issuecomment-1064909400
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally came around to trying it out. This module works very well! Thank you very much, @yayayayaka. 
Just one more thing that needs fixing: if one of the values in `.env` has whitespace, such as `MAIL_FROM_NAME=Snipe-IT Asset Management` it errors out:
```console
Failed to parse dotenv file due to unexpected whitespace. Failed at [Snipe-IT Asset Management].
```
