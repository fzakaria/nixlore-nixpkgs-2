From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vivado: init at 2017.2
Date: Mon, 02 Sep 2024 10:24:57 +0000
Message-ID: <93436.c2324377748@nixpkgs.nixlore.dev>
In-Reply-To: <93436@nixpkgs.nixlore.dev>
References: <93436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93436#issuecomment-2324377748
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli  I have tried your derivation and xsim simulation failed.
![image](https://github.com/user-attachments/assets/4f5d00aa-4e9b-43e5-a0d3-02d21389b0f1)

The reason is xsim.ini is from `/nix/store/` and it is read only.

![image](https://github.com/user-attachments/assets/29b4a3cf-717f-453d-a52a-ad036fcf951a)

Removing and replacing it with a real file also does not solve the issue. It just reappears.

I will be using vivado in a VM.
