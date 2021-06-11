From: "neumantm" <neumantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox on nixos-21-05: Tabs immediatly crash
Date: Fri, 11 Jun 2021 14:39:04 +0000
Message-ID: <126602.c859628579@nixpkgs.nixlore.dev>
In-Reply-To: <126602@nixpkgs.nixlore.dev>
References: <126602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126602#issuecomment-859628579
X-GitHub-Login: neumantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One major difference in about:support between running normally and with troubleshooting mode is the
`windowLayerManagerType`. In troubleshooting mode it is `Basic` and otherwise it is `WebRender`.
I attached exports of about:support
[about_support_troubleshooting.json.txt](https://github.com/NixOS/nixpkgs/files/6639200/about_support_troubleshooting.json.txt)
[about_support_normal.json.txt](https://github.com/NixOS/nixpkgs/files/6639201/about_support_normal.json.txt)
