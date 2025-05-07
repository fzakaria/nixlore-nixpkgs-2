From: "Xyz00777" <Xyz00777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM doesn't work with fingerprint login (fprintd)
Date: Wed, 07 May 2025 19:28:47 +0000
Message-ID: <239770.c2859990305@nixpkgs.nixlore.dev>
In-Reply-To: <239770@nixpkgs.nixlore.dev>
References: <239770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239770#issuecomment-2859990305
X-GitHub-Login: Xyz00777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

having the same problem and this two from above works to solve it
```
security.pam.services.login.fprintAuth = false;
security.pam.services.kde.fprintAuth = false;
```
