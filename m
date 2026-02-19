From: "Bishop-V" <Bishop-V@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM doesn't work with fingerprint login (fprintd)
Date: Thu, 19 Feb 2026 22:31:37 +0000
Message-ID: <239770.c3930522023@nixpkgs.nixlore.dev>
In-Reply-To: <239770@nixpkgs.nixlore.dev>
References: <239770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239770#issuecomment-3930522023
X-GitHub-Login: Bishop-V
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on 25.11, my login's were taking up to a minute to work by password until I set:
security.pam.services.login.fprintAuth = false;
They would still go through though regardless. Is this related to this issue? I've never enabled fprint for sddm specifically so I'm lost on why I had this behavior

Edit:
I've just removed it from my config again and the behavior is such that when I enter my password it will login after maybe a minute, but if I enter my password and then use the fingerprint scanner it goes through immediately.
