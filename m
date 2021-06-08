From: "tcmal" <tcmal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lldb: fix python lldb library
Date: Tue, 08 Jun 2021 12:37:44 +0000
Message-ID: <126091.c856728807@nixpkgs.nixlore.dev>
In-Reply-To: <126091@nixpkgs.nixlore.dev>
References: <126091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126091#issuecomment-856728807
X-GitHub-Login: tcmal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I left the python module in the normal output and just linked to the lib crate, since that seems more in line with what the developers intend, so there's no change to PYTHONPATH.
