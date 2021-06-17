From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modemmanager: 1.14.2 -> 1.16.6
Date: Thu, 17 Jun 2021 18:13:05 +0000
Message-ID: <127235.r686630883@nixpkgs.nixlore.dev>
In-Reply-To: <127235@nixpkgs.nixlore.dev>
References: <127235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127235#pullrequestreview-686630883
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes look okay:

- 1.16 https://lists.freedesktop.org/archives/modemmanager-devel/2021-February/008437.html

  - > A new 'qcom-soc' plugin is implemented to be able to use ModemManager in Qualcomm SoCs like the MSM8916 or MSM8974. This plugin uses a combination of RPMSG based control ports plus BAM-DMUX based network ports. This plugin is disabled by default, even when `--enable-all-plugins` is used, and if wanted it must be explicitly enabled with `--enable-plugin-qcom-soc`. Systems targeting this kind of SoCs, like postmarketos, should enable it. Standard distributions may or may not include it, up to the targeted hardware in each distribution.

    We can probably enable it when someone asks for it.

- 1.16.2 https://lists.freedesktop.org/archives/modemmanager-devel/2021-March/008460.html
- 1.16.4 https://lists.freedesktop.org/archives/modemmanager-devel/2021-April/008506.html
- 1.16.6 https://lists.freedesktop.org/archives/modemmanager-devel/2021-June/008660.html
  - aforementioned libqmi bump requirement


On unrelated note, we should probably add the freedesktop team to maintainers here as well.
