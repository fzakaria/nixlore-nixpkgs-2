From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cve-bin-tool: 3.0 -> 3.1.1
Date: Tue, 21 Jun 2022 13:15:32 +0000
Message-ID: <178406.c1161733930@nixpkgs.nixlore.dev>
In-Reply-To: <178406@nixpkgs.nixlore.dev>
References: <178406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178406#issuecomment-1161733930
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `packaging` in the inputs to avoid a runtime error. Prior to the changes it wasn't required so maybe a removed input was pulling it in.
