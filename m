From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.signify: init at 0.3.0
Date: Wed, 24 Feb 2021 16:12:32 +0000
Message-ID: <114054.c785188552@nixpkgs.nixlore.dev>
In-Reply-To: <114054@nixpkgs.nixlore.dev>
References: <114054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114054#issuecomment-785188552
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry, but the nix-review is wrong here.

There are tests for signify:
```
building '/nix/store/4fs1qad33wsshg1v4cr184sdvrry6nyw-python3.8-signify-0.3.0.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing setuptools-check-hook
Using setuptoolsCheckPhase
unpacking sources
unpacking source archive /nix/store/ipnziwh7gbj6ifha0z9f9n8ihasrk862-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 1614118198 of file source/update-ms-bundle.py
patching sources
configuring
no configure script, doing nothing
building
Executing setuptoolsBuildPhase
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/signify
copying signify/authroot.py -> build/lib/signify
copying signify/signeddata.py -> build/lib/signify
copying signify/authenticode.py -> build/lib/signify
copying signify/fingerprinter.py -> build/lib/signify
copying signify/exceptions.py -> build/lib/signify
copying signify/__init__.py -> build/lib/signify
copying signify/signerinfo.py -> build/lib/signify
copying signify/certificates.py -> build/lib/signify
copying signify/context.py -> build/lib/signify
copying signify/signed_pe.py -> build/lib/signify
copying signify/_compat.py -> build/lib/signify
creating build/lib/signify/asn1
copying signify/asn1/pkcs7.py -> build/lib/signify/asn1
copying signify/asn1/oids.py -> build/lib/signify/asn1
copying signify/asn1/__init__.py -> build/lib/signify/asn1
copying signify/asn1/helpers.py -> build/lib/signify/asn1
copying signify/asn1/spc.py -> build/lib/signify/asn1
copying signify/asn1/ctl.py -> build/lib/signify/asn1
running egg_info
creating signify.egg-info
writing signify.egg-info/PKG-INFO
writing dependency_links to signify.egg-info/dependency_links.txt
writing requirements to signify.egg-info/requires.txt
writing top-level names to signify.egg-info/top_level.txt
writing manifest file 'signify.egg-info/SOURCES.txt'
reading manifest file 'signify.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no previously-included files matching '*' found under directory 'docs/_build'
writing manifest file 'signify.egg-info/SOURCES.txt'
creating build/lib/signify/certs
copying signify/certs/README.rst -> build/lib/signify/certs
copying signify/certs/authenticode-bundle.pem -> build/lib/signify/certs
copying signify/certs/authenticode-legacy.pem -> build/lib/signify/certs
copying signify/certs/authroot.stl -> build/lib/signify/certs
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/signify
copying build/lib/signify/authroot.py -> build/bdist.linux-x86_64/wheel/signify
copying build/lib/signify/signeddata.py -> build/bdist.linux-x86_64/wheel/signify
copying build/lib/signify/authenticode.py -> build/bdist.linux-x86_64/wheel/signify
copying build/lib/signify/fingerprinter.py -> build/bdist.linux-x86_64/wheel/signify
copying build/lib/signify/exceptions.py -> build/bdist.linux-x86_64/wheel/signify
copying build/lib/signify/__init__.py -> build/bdist.linux-x86_64/wheel/signify
creating build/bdist.linux-x86_64/wheel/signify/asn1
copying build/lib/signify/asn1/pkcs7.py -> build/bdist.linux-x86_64/wheel/signify/asn1
copying build/lib/signify/asn1/oids.py -> build/bdist.linux-x86_64/wheel/signify/asn1
copying build/lib/signify/asn1/__init__.py -> build/bdist.linux-x86_64/wheel/signify/asn1
copying build/lib/signify/asn1/helpers.py -> build/bdist.linux-x86_64/wheel/signify/asn1
copying build/lib/signify/asn1/spc.py -> build/bdist.linux-x86_64/wheel/signify/asn1
copying build/lib/signify/asn1/ctl.py -> build/bdist.linux-x86_64/wheel/signify/asn1
copying build/lib/signify/signerinfo.py -> build/bdist.linux-x86_64/wheel/signify
creating build/bdist.linux-x86_64/wheel/signify/certs
copying build/lib/signify/certs/authenticode-legacy.pem -> build/bdist.linux-x86_64/wheel/signify/certs
copying build/lib/signify/certs/authroot.stl -> build/bdist.linux-x86_64/wheel/signify/certs
copying build/lib/signify/certs/README.rst -> build/bdist.linux-x86_64/wheel/signify/certs
copying build/lib/signify/certs/authenticode-bundle.pem -> build/bdist.linux-x86_64/wheel/signify/certs
copying build/lib/signify/certificates.py -> build/bdist.linux-x86_64/wheel/signify
copying build/lib/signify/context.py -> build/bdist.linux-x86_64/wheel/signify
copying build/lib/signify/signed_pe.py -> build/bdist.linux-x86_64/wheel/signify
copying build/lib/signify/_compat.py -> build/bdist.linux-x86_64/wheel/signify
running install_egg_info
Copying signify.egg-info to build/bdist.linux-x86_64/wheel/signify-0.3.0-py3.8.egg-info
running install_scripts
adding license file "LICENSE" (matched pattern "LICEN[CS]E*")
creating build/bdist.linux-x86_64/wheel/signify-0.3.0.dist-info/WHEEL
creating 'dist/signify-0.3.0-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'signify/__init__.py'
adding 'signify/_compat.py'
adding 'signify/authenticode.py'
adding 'signify/authroot.py'
adding 'signify/certificates.py'
adding 'signify/context.py'
adding 'signify/exceptions.py'
adding 'signify/fingerprinter.py'
adding 'signify/signed_pe.py'
adding 'signify/signeddata.py'
adding 'signify/signerinfo.py'
adding 'signify/asn1/__init__.py'
adding 'signify/asn1/ctl.py'
adding 'signify/asn1/helpers.py'
adding 'signify/asn1/oids.py'
adding 'signify/asn1/pkcs7.py'
adding 'signify/asn1/spc.py'
adding 'signify/certs/README.rst'
adding 'signify/certs/authenticode-bundle.pem'
adding 'signify/certs/authenticode-legacy.pem'
adding 'signify/certs/authroot.stl'
adding 'signify-0.3.0.dist-info/LICENSE'
adding 'signify-0.3.0.dist-info/METADATA'
adding 'signify-0.3.0.dist-info/WHEEL'
adding 'signify-0.3.0.dist-info/top_level.txt'
adding 'signify-0.3.0.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
installing
Executing pipInstallPhase
/build/source/dist /build/source
Processing ./signify-0.3.0-py3-none-any.whl
Requirement already satisfied: certvalidator>=0.11 in /nix/store/5ggbq82rl0l4va779yyl9lcd94az8mm5-python3.8-certvalidator-0.11.1/lib/python3.8/site-packages (from signify==0.3.0) (0.11.1)
Requirement already satisfied: pyasn1-modules in /nix/store/5vg54lkb23mpznp7lv2p5y3fp7n8nmyk-python3.8-pyasn1-modules-0.2.8/lib/python3.8/site-packages (from signify==0.3.0) (0.2.8)
Requirement already satisfied: pyasn1>=0.4.0 in /nix/store/wp184cbvgxqpx4xnq9pn28pqbglhps9v-python3.8-pyasn1-0.4.8/lib/python3.8/site-packages (from signify==0.3.0) (0.4.8)
Requirement already satisfied: oscrypto in /nix/store/b1gp4nkvzszx4ziv4ckivn4n1gzglkdv-python3.8-oscrypto-1.1.1/lib/python3.8/site-packages (from signify==0.3.0) (1.1.1)
Requirement already satisfied: asn1crypto in /nix/store/s790sxk947l7qzh4rk44z2ww544xckwv-python3.8-asn1crypto-1.4.0/lib/python3.8/site-packages (from signify==0.3.0) (1.4.0)
Requirement already satisfied: asn1crypto in /nix/store/s790sxk947l7qzh4rk44z2ww544xckwv-python3.8-asn1crypto-1.4.0/lib/python3.8/site-packages (from signify==0.3.0) (1.4.0)
Requirement already satisfied: oscrypto in /nix/store/b1gp4nkvzszx4ziv4ckivn4n1gzglkdv-python3.8-oscrypto-1.1.1/lib/python3.8/site-packages (from signify==0.3.0) (1.1.1)
Requirement already satisfied: asn1crypto in /nix/store/s790sxk947l7qzh4rk44z2ww544xckwv-python3.8-asn1crypto-1.4.0/lib/python3.8/site-packages (from signify==0.3.0) (1.4.0)
Requirement already satisfied: pyasn1>=0.4.0 in /nix/store/wp184cbvgxqpx4xnq9pn28pqbglhps9v-python3.8-pyasn1-0.4.8/lib/python3.8/site-packages (from signify==0.3.0) (0.4.8)
Installing collected packages: signify
Successfully installed signify-0.3.0
/build/source
Finished executing pipInstallPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2ihf8hyr9w4xqgwhzd30mly5hsvvkwva-python3.8-signify-0.3.0
strip is /nix/store/9f8y44vmjnwdjvzlff0gm3f3g6ycyyqy-binutils-2.35.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2ihf8hyr9w4xqgwhzd30mly5hsvvkwva-python3.8-signify-0.3.0/lib
patching script interpreter paths in /nix/store/2ihf8hyr9w4xqgwhzd30mly5hsvvkwva-python3.8-signify-0.3.0
checking for references to /build/ in /nix/store/2ihf8hyr9w4xqgwhzd30mly5hsvvkwva-python3.8-signify-0.3.0...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
running install tests
no Makefile or custom installCheckPhase, doing nothing
pythonCatchConflictsPhase
pythonRemoveBinBytecodePhase
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
setuptoolsCheckPhase
Executing setuptoolsCheckPhase
running test
WARNING: Testing via this command is deprecated and will be removed in a future version. Users looking for a generic test entry point independent of test runner are encouraged to use tox.
running egg_info
writing signify.egg-info/PKG-INFO
writing dependency_links to signify.egg-info/dependency_links.txt
writing requirements to signify.egg-info/requires.txt
writing top-level names to signify.egg-info/top_level.txt
reading manifest file 'signify.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no previously-included files matching '*' found under directory 'docs/_build'
writing manifest file 'signify.egg-info/SOURCES.txt'
running build_ext
test_extra_read (tests.test_asn1.GuardedBerDecodeTest) ... ok
test_normal_read (tests.test_asn1.GuardedBerDecodeTest) ... ok
test_read_error (tests.test_asn1.GuardedBerDecodeTest) ... ok
test_get_components (tests.test_asn1.RDNSequenceTest) ... ok
test_get_components_none (tests.test_asn1.RDNSequenceTest) ... ok
test_to_string (tests.test_asn1.RDNSequenceTest) ... ok
test_to_string_with_commas (tests.test_asn1.RDNSequenceTest) ... ok
test_conversion_gen (tests.test_asn1.TimeTest) ... ok
test_conversion_utc (tests.test_asn1.TimeTest) ... ok
test_acceptable_oid (tests.test_signerinfo.GetDigestAlgorithmTest) ... ok
test_non_hashlib_oid (tests.test_signerinfo.GetDigestAlgorithmTest) ... ok
test_non_null_parameters (tests.test_signerinfo.GetDigestAlgorithmTest) ... ok
test_null_parameters (tests.test_signerinfo.GetDigestAlgorithmTest) ... ok
test_unacceptable_oid (tests.test_signerinfo.GetDigestAlgorithmTest) ... ok
test_unknown_oid (tests.test_signerinfo.GetDigestAlgorithmTest) ... ok
test_certificate_can_be_opened (tests.test_authroot.AuthrootTestCase) ... ok
test_potential_chains (tests.test_context.ContextTestCase) ... ok
test_amount_of_certificates (tests.test_context.TrustedStoreTestCase) ... ok
test_revoked_certificate (tests.test_context.ValidationTestCase) ... ok
test_adjustments (tests.test_fingerprinter.FingerPrinterTestCase) ... ok
test_entire_blobs (tests.test_fingerprinter.FingerPrinterTestCase) ... ok
test_hash_block (tests.test_fingerprinter.FingerPrinterTestCase) ... ok
test_reasonable_interval (tests.test_fingerprinter.FingerPrinterTestCase) ... ok
test_0d8c_valid (tests.test_authenticode.AuthenticodeParserTestCase) ... ok
test_19e8_expired (tests.test_authenticode.AuthenticodeParserTestCase)
this is an expired sample ... ok
test_19e8_valid_within_period (tests.test_authenticode.AuthenticodeParserTestCase)
test whether the timestamp can be set on expired samples ... ok
test_2A6E (tests.test_authenticode.AuthenticodeParserTestCase) ... ok
test_3a7de393a36ca8911cd0842a9a25b058_valid_different_contenttype (tests.test_authenticode.AuthenticodeParserTestCase)
uses a different contenttype, 1.2.840.113549.1.9.16.1.4 instead of Data ... ok
test_7z1900_invalid_cve2020_0601 (tests.test_authenticode.AuthenticodeParserTestCase)
This tests against CVE-2020-0601 ... ok
test_jameslth_revoked (tests.test_authenticode.AuthenticodeParserTestCase)
this certificate is revoked ... ok
test_jameslth_valid_when_revocation_not_checked (tests.test_authenticode.AuthenticodeParserTestCase)
this certificate is revoked ... ok
test_modified_pciide_fails (tests.test_authenticode.AuthenticodeParserTestCase) ... ok
test_pciide (tests.test_authenticode.AuthenticodeParserTestCase) ... ok
test_simple (tests.test_authenticode.AuthenticodeParserTestCase) ... ok
test_software_update (tests.test_authenticode.AuthenticodeParserTestCase) ... ok
test_solwarwinds_valid_countersignature_rfc3161 (tests.test_authenticode.AuthenticodeParserTestCase)
Solarwinds includes a 1.3.6.1.4.1.311.3.3.1 type countersignature ... ok
test_sw_reporter (tests.test_authenticode.AuthenticodeParserTestCase)
Test for SHA256 hashes used in sig ... ok
test_whois_valid_countersignature_rfc3161 (tests.test_authenticode.AuthenticodeParserTestCase)
whois includes a 1.3.6.1.4.1.311.3.3.1 type countersignature ... ok
test_zonealarm_rfc3161_different_hash_and_digest_algorithms (tests.test_authenticode.AuthenticodeParserTestCase)
this tests a RFC3161 sample that has distinct hash and digest algorithms ... ok
test_all_trusted_certificates_are_trusted (tests.test_authenticode.CertificateTestCase) ... ok
test_no_duplicates_in_default_store (tests.test_authenticode.CertificateTestCase) ... ok
test_trust_fails (tests.test_authenticode.CertificateTestCase) ... ok

----------------------------------------------------------------------
Ran 42 tests in 52.823s

OK
```
