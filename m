From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop, element-web: init at 1.7.0
Date: Thu, 16 Jul 2020 19:34:11 +0000
Message-ID: <93134.c659624892@nixpkgs.nixlore.dev>
In-Reply-To: <93134@nixpkgs.nixlore.dev>
References: <93134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93134#issuecomment-659624892
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good question; Is it also using a different directory for the user data? If not, is it migrating accounts automatically?

Porting this to the stable branch might not be straightforward as this new version depends on Electron 9, which isn't available on release-20.03.
