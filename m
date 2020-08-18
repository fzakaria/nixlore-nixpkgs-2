From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: django is causing diskcache to be disabled in Python
Date: Tue, 18 Aug 2020 08:25:39 +0000
Message-ID: <95725.c675337405@nixpkgs.nixlore.dev>
In-Reply-To: <95725@nixpkgs.nixlore.dev>
References: <95725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95725#issuecomment-675337405
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For Django, you *always* need to override the entire Python package set, and set it to the Django version you want.
