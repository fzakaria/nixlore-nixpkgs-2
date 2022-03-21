From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox 98 uses incorrect wmclass
Date: Mon, 21 Mar 2022 14:51:16 +0000
Message-ID: <165107.c1073996061@nixpkgs.nixlore.dev>
In-Reply-To: <165107@nixpkgs.nixlore.dev>
References: <165107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165107#issuecomment-1073996061
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ sleep 1; swaymsg -t get_Tree | jq '.. | select(.type?) | select(.focused==true).app_id'
"firefox-default"
❯ sleep 1; swaymsg -t get_Tree | jq '.. | select(.type?) | select(.focused==true).app_id'
"firefox"
```

Preparing a batch of fixes that I will publish later today.
