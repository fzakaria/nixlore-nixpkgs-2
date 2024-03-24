From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paperless-ngx: classifier training hangs & times out
Date: Sun, 24 Mar 2024 07:47:39 +0000
Message-ID: <240591.c2016724563@nixpkgs.nixlore.dev>
In-Reply-To: <240591@nixpkgs.nixlore.dev>
References: <240591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240591#issuecomment-2016724563
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The culprit is `OMP_NUM_THREADS`. Setting it to 1 works around the issue.
