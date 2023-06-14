From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager + fortisslvpn can no longer connect after update
Date: Wed, 14 Jun 2023 19:57:10 +0000
Message-ID: <231038.c1591888919@nixpkgs.nixlore.dev>
In-Reply-To: <231038@nixpkgs.nixlore.dev>
References: <231038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231038#issuecomment-1591888919
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just echoing that for me the solution was also

```nix
{
  environment.etc.ppp.options.text = "ipcp-accept-remote";
}
```
