From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade default golang to 1.19
Date: Sat, 01 Oct 2022 01:19:23 +0000
Message-ID: <192333.c1264186443@nixpkgs.nixlore.dev>
In-Reply-To: <192333@nixpkgs.nixlore.dev>
References: <192333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192333#issuecomment-1264186443
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do we handle packages pinned with `buildGo117Module`?

They need to be fixed to not use 1.17 or eventually they'll be marked as broken when 1.17 is removed. Likely that most of the packages still on 1.17 require upstream fixes.
