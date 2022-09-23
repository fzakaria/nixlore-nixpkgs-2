From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mmex: mark broken
Date: Fri, 23 Sep 2022 13:15:42 +0000
Message-ID: <192613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192613
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mmex: mark broken

Initially with hash error:
![image](https://user-images.githubusercontent.com/5861043/191967836-e3048c19-fecb-41cf-8f8e-e210161e54b4.png)

Then, this:
![image](https://user-images.githubusercontent.com/5861043/191967943-e1bd2d31-f6df-4cc1-a08e-8752426874cc.png)

Logs: https://termbin.com/y2qx

Version v1.5.21 is available upstream. But failed as:

![image](https://user-images.githubusercontent.com/5861043/191968270-d3db6c6e-2289-4a56-b5d4-6a3878475c55.png)

Logs: https://termbin.com/cmk7

I don't want to dig any further. It is broken.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/192613
base-commit: 627c3b44e4c2b5d4654f31c84656b5585dbbd11e
