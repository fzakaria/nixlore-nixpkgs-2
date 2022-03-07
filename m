From: "ianmjones" <ianmjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wails: init at 2.0.0-beta.33
Date: Mon, 07 Mar 2022 01:05:02 +0000
Message-ID: <162947.c1060088848@nixpkgs.nixlore.dev>
In-Reply-To: <162947@nixpkgs.nixlore.dev>
References: <162947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162947#issuecomment-1060088848
X-GitHub-Login: ianmjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback @diogox.

> I think your derivation may be working on your machine because you have `pkg-config` installed locally, perhaps?

Yes, and also go, gcc, npm etc (which I suspect you have installed too as you haven't complained about them being missing :wink:).

I kinda assumed that anyone using wails would ensure that they had the expected dependencies installed, but you're right, I shouldn't make that assumption.

So I've pushed an updated version that ensures the apps that wails calls are in the PATH used by the wrapper.
