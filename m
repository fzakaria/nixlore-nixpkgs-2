From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graylog : the system group graylog is not created by the nixos module
Date: Sat, 12 Mar 2022 21:03:01 +0000
Message-ID: <163571.c1065962277@nixpkgs.nixlore.dev>
In-Reply-To: <163571@nixpkgs.nixlore.dev>
References: <163571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163571#issuecomment-1065962277
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting. Your first proposition
```
{
 users.groups = mkIf (cfg.user == "graylog") {  graylog = {}; }; 
}
```
looks good to me. Would you mind opening a PR?
