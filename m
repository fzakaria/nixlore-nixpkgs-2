From: "holymonson" <holymonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.darling.src: fix build on case-sensitive filesystems
Date: Sun, 24 Jan 2021 11:26:34 +0000
Message-ID: <107431.c766331941@nixpkgs.nixlore.dev>
In-Reply-To: <107431@nixpkgs.nixlore.dev>
References: <107431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107431#issuecomment-766331941
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl this has been fixed on upstream https://github.com/darlinghq/darling/commit/ea5f07d38a0d4667b4fdda42b131250e4b7c7296 , should we use an updated source instead of fixing it here? We need darling to update xnu and Libsystem.
