From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_systemd:_allow_custom_unit_folders_to_be_config?= =?utf-8?q?ured_with_SYSTEMD=5FUNIT=E2=80=A6?=
Date: Thu, 25 Mar 2021 09:47:40 +0000
Message-ID: <116455.c806510416@nixpkgs.nixlore.dev>
In-Reply-To: <116455@nixpkgs.nixlore.dev>
References: <116455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116455#issuecomment-806510416
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse in systemd 248 we'll be able to change the environment without reboot. From the release notes:

The environment block of the manager itself may be configured through
          a new ManagerEnvironment= setting in system.conf or user.conf. This
          complements existing ways to set the environment block (the kernel
          command line for the system manager, the inherited environment and
          user@.service unit file settings for the user manager).
