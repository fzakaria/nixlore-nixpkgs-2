From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser: init at 12.0.4
Date: Wed, 12 Apr 2023 17:57:00 +0000
Message-ID: <225322.c1505700469@nixpkgs.nixlore.dev>
In-Reply-To: <225322@nixpkgs.nixlore.dev>
References: <225322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225322#issuecomment-1505700469
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've simplified the package a bit. I'm using a simple `makeWrapper` setup now instead of the custom wrapper.
The removed profile directory handling also allows users to specify their own profiles.
