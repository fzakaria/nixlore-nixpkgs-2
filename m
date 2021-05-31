From: "Melkor333" <Melkor333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 99: imagemagick-6.9.11-60: 79 advisories [9.8]
Date: Mon, 31 May 2021 06:12:30 +0000
Message-ID: <113454.c851213074@nixpkgs.nixlore.dev>
In-Reply-To: <113454@nixpkgs.nixlore.dev>
References: <113454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113454#issuecomment-851213074
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finallly found some time to go through the last batch. Links to the fixes could be found for all of the following CVE's on the security tracker ( https://security-tracker.debian.org/tracker/CVE-XXXX-XXXXX ).

The NIST won't update CVE's which are "later introduced" without a prove. But I'll wait for the NIST to fix the configurations and go through the next coming up vulnerability roundup which should have way less CVE's listed than all current Issues and will try to get a prove for these CVEs.

In my opinion we can already close this issue aswell as #124642 and #116883, as none of the listed CVE in either of those tickets are really relevant.

| CVE Number | Refs | Fixed Version |
| ------------------ | --- | --- |
| [CVE-2019-13133](https://nvd.nist.gov/vuln/detail/CVE-2019-13133) | https://security-tracker.debian.org/tracker/CVE-2019-13133 | Apparently not affected (starting at 7.x, exact introduction unknown, needs prove)
| [CVE-2019-13134](https://nvd.nist.gov/vuln/detail/CVE-2019-13134) | https://security-tracker.debian.org/tracker/CVE-2019-13134 | Later Introduced (needs prove)
| [CVE-2020-25663](https://nvd.nist.gov/vuln/detail/CVE-2020-25663) | Introduction: https://github.com/ImageMagick/ImageMagick/commit/0c69c477e65d2a2695278ca614ffb9a3385137bc  (7.0.8-56) https://github.com/ImageMagick/ImageMagick/commit/8ed707a93fc4c7b3193dd562f07c4a1cc63cc19d (7.0.8-57) | First vulnerable version: 7.0.8-56
| [CVE-2020-25665](https://nvd.nist.gov/vuln/detail/CVE-2020-25665) | https://github.com/ImageMagick/ImageMagick6/commit/ca80e93cc887fb8971ceba2eead2c74e2b927df4 | 6.9.10-68
| [CVE-2020-25667](https://nvd.nist.gov/vuln/detail/CVE-2020-25667) | https://github.com/ImageMagick/ImageMagick6/commit/14ba3e46a66c4799d643c7b959792e185c6599c7 | 6.9.10-69
| [CVE-2020-25674](https://nvd.nist.gov/vuln/detail/CVE-2020-25674) | https://github.com/ImageMagick/ImageMagick6/commit/2fdff8e040cd4401498d89f3c3d1f89cffd118b0 | 6.9.10-68
| [CVE-2020-25676](https://nvd.nist.gov/vuln/detail/CVE-2020-25676) | https://github.com/ImageMagick/ImageMagick6/commit/94aeb3c40d25aee1051ba8eb3a31601558ef2506 | 6.9.10-69
| [CVE-2020-27750](https://nvd.nist.gov/vuln/detail/CVE-2020-27750) | https://github.com/ImageMagick/ImageMagick6/commit/c7038e710ad0204d6cb37a0229fc55f6f8a8662f | 6.9.10-68
| [CVE-2020-27753](https://nvd.nist.gov/vuln/detail/CVE-2020-27753) | https://github.com/ImageMagick/ImageMagick6/commit/6f5d3d2cd94eb8361e07546c4bf72cb60681b984 | 6.9.10-69
| [CVE-2020-27756](https://nvd.nist.gov/vuln/detail/CVE-2020-27756) | introduced: https://github.com/ImageMagick/ImageMagick6/commit/7dd318e6f7f86eb41e474e3131c59ea26af6c1b2 fixed: https://github.com/ImageMagick/ImageMagick6/commit/d3d96f05950275b916207bf9df03640ef3e9fd6e | vulnerable: 6.9.9-34 up to (excluding) 6.9.10-69 and 7.0.0 up to (excluding) 7.0.9-0
| [CVE-2020-27760](https://nvd.nist.gov/vuln/detail/CVE-2020-27760) | https://github.com/ImageMagick/ImageMagick6/commit/83cd04f580ccf4cc194813777c1fcfba78e602aa | 6.9.10-68
| [CVE-2020-27762](https://nvd.nist.gov/vuln/detail/CVE-2020-27762) | https://github.com/ImageMagick/ImageMagick6/commit/3e10f7c3c9f0394dfd6ebd372bc34a172dabc8ff | 6.9.10-68
| [CVE-2020-27770](https://nvd.nist.gov/vuln/detail/CVE-2020-27770) | https://github.com/ImageMagick/ImageMagick6/commit/c01495f91ac71c5205f52713430b68e80d851149 | 6.9.10-68
| [CVE-2021-20176](https://nvd.nist.gov/vuln/detail/CVE-2021-20176) | https://github.com/ImageMagick/ImageMagick6/commit/90255f0834eead08d59f46b0bda7b1580451cc0f | 6.9.11-57
| [CVE-2020-25666](https://nvd.nist.gov/vuln/detail/CVE-2020-25666) | https://github.com/ImageMagick/ImageMagick6/commit/91ae12c57f3b9b23f2072462c27a8378b59f395e | 6.9.10-69
| [CVE-2020-25675](https://nvd.nist.gov/vuln/detail/CVE-2020-25675) | https://github.com/ImageMagick/ImageMagick6/commit/6b169173585127299f4724f7880b575879c7f033 | 6.9.10-69
| [CVE-2020-27751](https://nvd.nist.gov/vuln/detail/CVE-2020-27751) | https://github.com/ImageMagick/ImageMagick6/commit/879bb6a13ece5508cd983bc3d64ced23900b60ee | 6.9.10-69
| [CVE-2020-27755](https://nvd.nist.gov/vuln/detail/CVE-2020-27755) | https://github.com/ImageMagick/ImageMagick6/commit/f9191f9e388330c8e22661b42092cc78a29a5d6f | 6.9.10-69
| [CVE-2020-27757](https://nvd.nist.gov/vuln/detail/CVE-2020-27757) | https://github.com/ImageMagick/ImageMagick6/commit/ded073520c133421f842160d3a9e207788f55a90 | 6.9.10-68
| [CVE-2020-27758](https://nvd.nist.gov/vuln/detail/CVE-2020-27758) | https://github.com/ImageMagick/ImageMagick6/commit/e5e15b4456c825f78554e2ef1cc6344fa1218448 | 6.9.10-68
| [CVE-2020-27759](https://nvd.nist.gov/vuln/detail/CVE-2020-27759) | https://github.com/ImageMagick/ImageMagick6/commit/460dea07066e2001bc4671fcd8d53233f0fc29b3 | 6.9.10-68
| [CVE-2020-27761](https://nvd.nist.gov/vuln/detail/CVE-2020-27761) | https://github.com/ImageMagick/ImageMagick6/commit/14c90fb315eb3666a4cf6d784cbde74c69c934ec | 6.9.10-69
| [CVE-2020-27763](https://nvd.nist.gov/vuln/detail/CVE-2020-27763) | https://github.com/ImageMagick/ImageMagick6/commit/cc0944d57f846c839905d573503ab055b34090e4 | 6.9.10-68
| [CVE-2020-27765](https://nvd.nist.gov/vuln/detail/CVE-2020-27765) | https://github.com/ImageMagick/ImageMagick6/commit/4321934be544bc2888c6799fd6b50d8188a3d832 | 6.9.10-69
| [CVE-2020-27767](https://nvd.nist.gov/vuln/detail/CVE-2020-27767) | https://github.com/ImageMagick/ImageMagick6/commit/c2f66e7fc9189a652f77a021bd047c4146d634d1 | 6.9.10-69
| [CVE-2020-27771](https://nvd.nist.gov/vuln/detail/CVE-2020-27771) | https://github.com/ImageMagick/ImageMagick6/commit/a07ecde4c1c3a3efaa628434adc903295f6bb2b3 | 6.9.10-69
| [CVE-2020-27772](https://nvd.nist.gov/vuln/detail/CVE-2020-27772) | https://github.com/ImageMagick/ImageMagick6/commit/7f819ef8855608d9cb1ded5e4f30cdfff1da7c11 | 6.9.10-69
| [CVE-2020-27773](https://nvd.nist.gov/vuln/detail/CVE-2020-27773) | https://github.com/ImageMagick/ImageMagick6/commit/be6ffd9f283c2681d74469db8b000701665cf034 | 6.9.10-69
| [CVE-2020-27775](https://nvd.nist.gov/vuln/detail/CVE-2020-27775) | https://github.com/ImageMagick/ImageMagick6/commit/78d9987ae80a95865c9f139afde0dcf3fd832ddc | 6.9.10-69
| [CVE-2020-27776](https://nvd.nist.gov/vuln/detail/CVE-2020-27776) | https://github.com/ImageMagick/ImageMagick6/commit/3e21bc8a58b4ae38d24c7e283837cc279f35b6a5 | 6.9.10-69
