From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paperless-ngx: classifier training hangs & times out
Date: Tue, 30 Jan 2024 07:57:45 +0000
Message-ID: <240591.c1916264431@nixpkgs.nixlore.dev>
In-Reply-To: <240591@nixpkgs.nixlore.dev>
References: <240591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240591#issuecomment-1916264431
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing we could perhaps try somehow is to prevent BLAS from loading somehow because the upstream wheels for numpy somehow don't include any BLAS implementation at all and therefore neither does the paperless-ngx docker image.
