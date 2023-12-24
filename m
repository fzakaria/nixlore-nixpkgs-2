From: "sgremyachikh" <sgremyachikh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager + fortisslvpn can no longer connect after update
Date: Sun, 24 Dec 2023 13:10:17 +0000
Message-ID: <231038.c1868513910@nixpkgs.nixlore.dev>
In-Reply-To: <231038@nixpkgs.nixlore.dev>
References: <231038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231038#issuecomment-1868513910
X-GitHub-Login: sgremyachikh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Folks. Its better to use `openconnect` instead of `openfortivpn`:
1. CLI way: 
```shell
echo $vpn_password | sudo openconnect --prot=your-gateway.domain.net:443 -u user@domain.net --passwd-on-stdin
```
3. GUI way (NetworkManager): chose `openconnect`
![image](https://github.com/NixOS/nixpkgs/assets/54742172/0421726a-f62d-42a7-b0fb-5eccbea8503f)
![image](https://github.com/NixOS/nixpkgs/assets/54742172/87b97f4b-5c88-4140-a4f1-6d3ba9709843)
