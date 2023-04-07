From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Set up XDG Base Directory environment variables
Date: Fri, 07 Apr 2023 12:40:20 +0000
Message-ID: <224525.c1500253904@nixpkgs.nixlore.dev>
In-Reply-To: <224525@nixpkgs.nixlore.dev>
References: <224525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224525#issuecomment-1500253904
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They are non-compliant in that they do not use the implicit default values 

I've never come across anything like this. Anyway, I think the point of these variables is to customise the default locations of the XDG directories, without setting hunders of application-specific variables. For example, I like them to be visible so I rename them to etc, bin, var.
I don't understand why you're saying this is something "dirty" to have in the `xdg` namespace.
