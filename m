From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update python3Packages.apache-airflow >= 1.10.13
Date: Fri, 11 Dec 2020 17:14:20 +0000
Message-ID: <106671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106671
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few securiity vulnerabilities have been discovered in Apache Airflow before 1.10.13:

- CVE-2020-17513: Apache Airflow Server-Side Request Forgery (SSRF) in Charts & Query View (Kaxil Naik <kaxilnaik@...che.org>)
  https://www.openwall.com/lists/oss-security/2020/12/11/2
- 2020/12/11 #3: CVE-2020-17511: Apache Airflow Admin password gets logged in plain text (Kaxil Naik <kaxilnaik@...che.org>)
  https://www.openwall.com/lists/oss-security/2020/12/11/3
- 2020/12/11 #2: CVE-2020-17515: Apache Airflow Reflected XSS via Origin Parameter (Kaxil Naik <kaxilnaik@...che.org>)
  https://www.openwall.com/lists/oss-security/2020/12/11/4

@bhipple @costrouc @ingenieroariel @drewrisinger

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106671
