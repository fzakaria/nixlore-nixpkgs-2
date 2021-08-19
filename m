From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: smbprotocol tests fail on macOS
Date: Thu, 19 Aug 2021 03:49:46 +0000
Message-ID: <128312.c901587288@nixpkgs.nixlore.dev>
In-Reply-To: <128312@nixpkgs.nixlore.dev>
References: <128312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128312#issuecomment-901587288
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 This was fixed by 861f36d871ce0354b0e26ee02d2fbda54a787062 (yes, the commit is for another package but it fixed smbprotocol).

smbprotocol 1.6.1 builds fine on Darwin.
