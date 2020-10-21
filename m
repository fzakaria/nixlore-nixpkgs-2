From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss: 3.57 -> 3.59
Date: Wed, 21 Oct 2020 13:20:01 +0000
Message-ID: <100765.c713565602@nixpkgs.nixlore.dev>
In-Reply-To: <100765@nixpkgs.nixlore.dev>
References: <100765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100765#issuecomment-713565602
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bad "luck":
```
In file included from Unified_cpp_security_ct0.cpp:29:
/build/firefox-82.0/security/ct/CTLogVerifier.cpp:42:54: error: non-virtual member function marked 'override' h
                         const Input*, const Input*) override {
                                                     ^
```
EDIT: same for ESR 78.4.0.
