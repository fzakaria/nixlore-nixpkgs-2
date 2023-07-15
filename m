From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide NixOS module option to enable the paperless exporter.
Date: Sat, 15 Jul 2023 09:34:14 +0000
Message-ID: <242084.c1636720770@nixpkgs.nixlore.dev>
In-Reply-To: <242084@nixpkgs.nixlore.dev>
References: <242084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242084#issuecomment-1636720770
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The emoji was more meant as a frown.

I also agree that this export/backup functionality is desirable; especially given that upstream includes a tool for that purpose.

As long as it works and is maintained, I don't see why we shouldn't include it.

> If the service also takes care of stopping and restarting paperless, that would be quite convenient (and more correct than what I currently rely on) :)

Does the document_exporter not take care of locking etc. to export a consistent state? If so, I'd honestly consider that a bug.
