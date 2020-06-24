From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytree: init at 2.02
Date: Wed, 24 Jun 2020 00:28:39 +0000
Message-ID: <91373.c648508151@nixpkgs.nixlore.dev>
In-Reply-To: <91373@nixpkgs.nixlore.dev>
References: <91373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91373#issuecomment-648508151
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually please disregard the suggestions regarding reproducibility. The situation with the linked commit was different, there the files to be gzipped have been dynamically created by the make process. Here they are part of the source archive and hence already have a fixed timestamp.
