From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Sun, 27 Nov 2022 17:59:03 +0000
Message-ID: <201859.c1328305882@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1328305882
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abathur `patsh` is still very early in its development, rejecting unknown commands is a planned feature

`resholve` is also used for simpler cases as an alternative to a PATH wrapper in nixpkgs, for example [sx](https://github.com/NixOS/nixpkgs/pull/203279/commits/f8e9ad4168896ab5c4b4823b7ba6c0f867cea065) in which the `patsh`ed script is basically the identical to the `resholve` version
