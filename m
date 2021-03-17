From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kakoune: Update plugins and fix powerline plugin
Date: Wed, 17 Mar 2021 12:42:55 +0000
Message-ID: <116485.c801051195@nixpkgs.nixlore.dev>
In-Reply-To: <116485@nixpkgs.nixlore.dev>
References: <116485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116485#issuecomment-801051195
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Take out the update of `auto-pairs-kak`, the updated `auto-pairs-kak` needs #115011, otherwise it fails to load.
