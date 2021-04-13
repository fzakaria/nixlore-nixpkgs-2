From: "enderger" <enderger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VScodium 1.55.0 not working on darwin
Date: Tue, 13 Apr 2021 22:05:22 +0000
Message-ID: <119360.c819083670@nixpkgs.nixlore.dev>
In-Reply-To: <119360@nixpkgs.nixlore.dev>
References: <119360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119360#issuecomment-819083670
X-GitHub-Login: enderger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, like most electron apps, to fix this would require a separate expression for Darwin to build (the file structure of Electron is very different on OSX compared to Windows and Linux).
