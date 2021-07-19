From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hockeypuck: init at 2.1.0
Date: Mon, 19 Jul 2021 01:06:29 +0000
Message-ID: <130528.r709085824@nixpkgs.nixlore.dev>
In-Reply-To: <130528@nixpkgs.nixlore.dev>
References: <130528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130528#pullrequestreview-709085824
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Awesome!

Another way to achieve the same thing would be like [this](https://github.com/NixOS/nixpkgs/commit/4a80006181a7a8bea0d453c254698a23e0d72749). The difference being that in the version I posted a few values require `lib.mkForce` to override.
You likely want the user to be able to override `loglevel` without thinking about it, but the `webroot` probably shouldn't be changed unless the user **really** knows what they are doing. With the version I posted the user can simple set a `loglevel` to any value without any problem, but would need to use `lib.mkForce` to change the `webroot` - meaning they have to think about whether they really want to override the value or not.

Looks good as is, but thought I would mention the other way just in case. Great job, please feel free to merge whenever ready :+1:

Reviewed-by: aanderse <aanderse@users.noreply.github.com>
