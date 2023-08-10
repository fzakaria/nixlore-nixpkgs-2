From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_azure-cli:_2.50.0_=E2=86=92_2.51.0?=
Date: Thu, 10 Aug 2023 08:34:21 +0000
Message-ID: <248187.c1672796682@nixpkgs.nixlore.dev>
In-Reply-To: <248187@nixpkgs.nixlore.dev>
References: <248187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248187#issuecomment-1672796682
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Mic92,

I've ran into this issue as well before bumping msal from 1.20.0 to 1.24.0b1, just before doing the latest commit bumping msal to 1.24.0b1 : https://github.com/AzureAD/microsoft-authentication-library-for-python/commit/cb4aa61f06787bf4b9f5bdf8464c64476e506efb#diff-fa602a8a75dc9dcc92261bac5f533c2a85e34fcceaff63b3a3a81d9acde2fc52R61
> cryptography>=0.6,<44

Was the nixpkgs-review building with the latest commit ?
I gave it a try just in case, it is building successfully on my end
![image](https://github.com/NixOS/nixpkgs/assets/14914796/f3f84c1d-cfa6-4cb7-9cc7-f3a3c0d2b14a)
