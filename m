From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update-users-groups.pl malformed JSON string, neither array, object, number, string or atom, at character offset 0
Date: Sat, 14 Aug 2021 20:25:38 +0000
Message-ID: <126971.c898955246@nixpkgs.nixlore.dev>
In-Reply-To: <126971@nixpkgs.nixlore.dev>
References: <126971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126971#issuecomment-898955246
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check the contents of `/var/lib/nixos/auto-subuid-map` and ensure that it is valid JSON like:
```
❯ cat /var/lib/nixos/auto-subuid-map 
{"matthew":100000}
```
