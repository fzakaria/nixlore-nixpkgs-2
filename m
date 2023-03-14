From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rootless podman service fails to start
Date: Tue, 14 Mar 2023 14:40:16 +0000
Message-ID: <221084.c1468227073@nixpkgs.nixlore.dev>
In-Reply-To: <221084@nixpkgs.nixlore.dev>
References: <221084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221084#issuecomment-1468227073
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the error message is the same

Which error message? 

> When I add shadow package to override the path of the systemd user service,

If you're still doing this remove it, the podman module handles it.
