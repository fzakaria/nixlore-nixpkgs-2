From: "ammesonb" <ammesonb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gogs configuration parameters invalid
Date: Mon, 21 Aug 2023 14:16:34 +0000
Message-ID: <237951.c1686420350@nixpkgs.nixlore.dev>
In-Reply-To: <237951@nixpkgs.nixlore.dev>
References: <237951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237951#issuecomment-1686420350
X-GitHub-Login: ammesonb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to work around this by providing the `extraConfig` with the proper parameters for v13. It appears the removed settings are simply ignored, including the unnecessary host/port that was causing my connection failure
