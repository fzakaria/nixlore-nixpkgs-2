From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-tools: init at 31.0.0p1
Date: Sun, 30 May 2021 20:34:33 +0000
Message-ID: <124992.c851057533@nixpkgs.nixlore.dev>
In-Reply-To: <124992@nixpkgs.nixlore.dev>
References: <124992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124992#issuecomment-851057533
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The good news is that only the vendored BoringSSL seems to use Go modules (`./vendor/boringssl/go.sum`) but unfortunately we seem to lack an equivalent of #112500 for Go. We could use a workaround but since this'll likely affect more and more Nixpkgs packages it would be nice if we could implement a general abstraction. I'll open a dedicated issue for that. Edit: #124993.
