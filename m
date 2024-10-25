From: "marcelomrwin" <marcelomrwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest ansible fails to run with "unsupported locale setting"
Date: Fri, 25 Oct 2024 21:57:46 +0000
Message-ID: <223151.c2438937004@nixpkgs.nixlore.dev>
In-Reply-To: <223151@nixpkgs.nixlore.dev>
References: <223151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223151#issuecomment-2438937004
X-GitHub-Login: marcelomrwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`LC_ALL="C.UTF-8" ansible-playbook ...`

Fixed the issue. Don't need to change anything.
