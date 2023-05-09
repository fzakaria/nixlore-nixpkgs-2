From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.libhwy: fix build
Date: Tue, 09 May 2023 08:00:47 +0000
Message-ID: <230761.c1539640994@nixpkgs.nixlore.dev>
In-Reply-To: <230761@nixpkgs.nixlore.dev>
References: <230761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230761#issuecomment-1539640994
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been getting a lot of grief from the new libhwy too.  If you pass it an `-mtune=` flag on `aarch64` you get failed inlining errors.
