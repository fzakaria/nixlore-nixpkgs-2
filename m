From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking issue for Qt/KDE issues on 20.09
Date: Sun, 01 Nov 2020 10:30:56 +0000
Message-ID: <102340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102340
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
We have a bunch of issues on 20.09. They're fixed first on master, when appliceable, and then backported.

## Versions in use 

### Versions on 20.09
- Qt 5.15.0 but different versions are used for different parts, causing trouble.
- Frameworks 5.73.0
- Plasma 5.18.5
- Applications 20.08.1

We need to consider the support of these versions during the period 20.09 is supported. Brief description regarding the issues of different combinations of versions https://github.com/NixOS/nixpkgs/pull/98657#issuecomment-702899094. 

Note, however, I have no difficulties with the setup we have on master https://github.com/NixOS/nixpkgs/pull/101369.

### Versions on master
- Qt 5.15.0 (and 5.15.1 with #102216)
- Frameworks 5.73.0
- Plasma 5.18.5
- Applications 20.08.2

[Plasma release schedule](https://community.kde.org/Schedules/Plasma_5#Support_status_by_Release_Series)

cc @doronbehar @ttuegel 

## Issues
- [x] `systemsettings5` partially broken https://github.com/NixOS/nixpkgs/issues/102253 .
- [x] notification center is broken https://github.com/NixOS/nixpkgs/issues/102281 .
- [x] wallet is not unlocked https://github.com/NixOS/nixpkgs/issues/101904 .
- [x] digikam is broken https://github.com/NixOS/nixpkgs/issues/98879 .
- [x] virtualbox is broken in combination with plasma https://github.com/NixOS/nixpkgs/issues/101023 .
- [x] qt5.style is not working for mixed qt versions? https://github.com/NixOS/nixpkgs/issues/98009 (Fix: https://github.com/NixOS/nixpkgs/pull/102594 ).
- [ ] Can't set default browser ([comment here](https://github.com/NixOS/nixpkgs/issues/102340#issuecomment-722625505)).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102340
