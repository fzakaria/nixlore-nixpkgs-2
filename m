From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: init at 1.1.1
Date: Mon, 21 Aug 2023 10:24:58 +0000
Message-ID: <248972.c1686061680@nixpkgs.nixlore.dev>
In-Reply-To: <248972@nixpkgs.nixlore.dev>
References: <248972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248972#issuecomment-1686061680
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you pull https://github.com/OPNA2608/nixpkgs/commit/161b8dcc9cd090b8b1927f95021d24a221a26d06 into this?

This will offer the following option:
![image](https://github.com/NixOS/nixpkgs/assets/23431373/8f4731f8-f483-4983-9f19-72af0e0be915)
which should install `coolercontrol-gui` for the user and set up the `coolercontrol-liqctld` & `coolercontrold` system services, with a workaround for #81138.
