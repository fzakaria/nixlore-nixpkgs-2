From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide NixOS module option to enable the paperless exporter.
Date: Sat, 15 Jul 2023 13:38:16 +0000
Message-ID: <242084.c1636772121@nixpkgs.nixlore.dev>
In-Reply-To: <242084@nixpkgs.nixlore.dev>
References: <242084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242084#issuecomment-1636772121
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does the document_exporter not take care of locking etc. to export a consistent state? If so, I'd honestly consider that a bug.

No, as @erikarvstedt quoted from the [manual](https://docs.paperless-ngx.com/administration/) before: “Before making backups, make sure that paperless is not running.”
